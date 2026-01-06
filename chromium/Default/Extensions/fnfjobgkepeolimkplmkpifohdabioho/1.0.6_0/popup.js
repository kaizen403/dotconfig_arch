/** Popup view changing logic **/
const changeView = (viewName, metadata = undefined) => {
    let viewIds = [
        "guestView",
        // "confirmLoginView",
        "loggedInDefaultView",
        "logInLinkedInAccountView",
        "loggedInLinkedInAccountView",
        "loadingView",
    ];
    if (!viewIds.includes(viewName)) {
        // Todo: handle error
        return;
    }

    for (let id of viewIds) {
        document.getElementById(id).style.display = id !== viewName ? 'none' : 'flex';
    }

    document.dispatchEvent(new CustomEvent("changedView", { detail: { metadata: metadata, viewId: viewName } }));
}

/** Listeners **/
document.addEventListener("changedView", async (e) => {
    switch (e.detail.viewId) {
        case "loggedInDefaultView": {
            let sessionData = await getTenantIdentity();
            document.getElementById("loggedInEmail").innerText = sessionData?.['email'] ?? "";
            const onLinkedIn = await isOnLinkedin();
            document.getElementById("goToLinkedInButton").style.display = onLinkedIn ? 'none' : 'inline-block';
            break;
        }
        case "loggedInLinkedInAccountView": {
            let profile = await getAccountProfile();
            document.getElementById("linkedInAccName2").innerText = [(profile?.firstName ?? ""), (profile?.lastName ?? "")].join(" ");
            if (profile.profileImage)
                document.getElementById("liLoginProfileImage2").src = profile.profileImage;
            break;
        }
        case "logInLinkedInAccountView": {
            let profile = await getAccountProfile();
            document.getElementById("linkedInAccName").innerText = [(profile?.firstName ?? ""), (profile?.lastName ?? "")].join(" ");
            document.getElementById("liAccFirstName").innerText = profile?.firstName ?? "";
            document.getElementById("liAccFirstNameW").innerText = profile?.firstName ?? "";
            if (profile.profileImage)
                document.getElementById("liLoginProfileImage").src = profile.profileImage;

            const areWorkspacesEnabled = e.detail.metadata.areWorkspacesEnabled;

            if (areWorkspacesEnabled){
                const workspaces = await getOrganizationUnitsWhereUserHasPermissions();

                if(workspaces.length === 0){
                    document.getElementById("liLoginLoading").style.display = 'none';
                    let errorMessageElement = document.getElementById("loginErrorMessage");
                    errorMessageElement.style.display = 'block';
                    errorMessageElement.innerText = "You do not have permission to manage senders"
                    break;
                }

                const currentLoginInformation = await getCurrentLoginInformation();
                const isWorkspacesFeatureFlagEnabled = !!currentLoginInformation?.tenant?.featureFlags?.Workspaces;

                document.getElementById("liLoginLoading").style.display = 'none';

                const selectEl = document.getElementById('workspaceSelector');
                workspaces.forEach(workspace => {
                    const option = document.createElement('option');
                    option.value = workspace.id;
                    option.textContent = workspace.displayName;
                    selectEl.appendChild(option);
                });

                if(isWorkspacesFeatureFlagEnabled){
                    document.getElementById("workspaceSelect").style.display = 'block';
                    document.getElementById("liLoginTitle").style.display = 'block';
                    document.getElementById('selectWorkspaceConfirmButton').style.display = 'block';
                } else {
                    document.getElementById('goBackToWorkspaceSelector').style.display = 'none';
                    goToLogInLinkedInAccountView(areWorkspacesEnabled);
                }
            } else {
                document.getElementById('goBackToWorkspaceSelector').style.display = 'none';
                document.getElementById("liLoginLoading").style.display = 'none';
                goToLogInLinkedInAccountView(areWorkspacesEnabled);
            }

            break;
        }
        case "guestView": {
            if (e.detail.metadata.logInButton === false)
                document.getElementById("logIntoHeyReachButton").style.display = 'none';
            break;
        }
    }
});

const initiateView = async () => {
    changeView('loadingView');
    const onHeyReach = await isOnHeyReach();
    const onLinkedIn = await isOnLinkedin();
    const heyReachTenantAuthenticated = await isTenantAuthenticated();
    if (heyReachTenantAuthenticated) {
        const liAtCookie = await extractCookie("li_at");
        if (liAtCookie) {
            let accountConnectedToHeyReach;
            try {
                accountConnectedToHeyReach = await checkIfAccountIsConnected();
            } catch (e) {
                changeView("guestView", { logInButton: true });
            }
            if (accountConnectedToHeyReach) {
                document.getElementById("successLoginMessage").classList.remove("info-message");
                document.getElementById("successLoginMessage").classList.add("info-message-hide");
                changeView("loggedInLinkedInAccountView");
            } else {
                const areWorkspacesEnabled = await checkIfWorkspacesAreEnabled();
                document.getElementById("loginErrorMessage").style.display = 'none';
                document.getElementById("liLoginNotLoading").style.display = 'none';
                document.getElementById("liLoginNotLoadingW").style.display = 'flex';
                changeView('logInLinkedInAccountView', { areWorkspacesEnabled: areWorkspacesEnabled });
            }
        } else {
            changeView("loggedInDefaultView");
        }
    } else {
        changeView("guestView", { logInButton: !onHeyReach });
    }
}

document.addEventListener("DOMContentLoaded", async () => {
    // Initiate screen based on state
    void initiateView();

    // Setup button listeners
    // Login button on the initial screen
    document.getElementById("logIntoHeyReachButton").addEventListener('click', async () => {
        const onHeyReach = await isOnHeyReach();
        if (!onHeyReach)
            loadHeyReachInNewTab();
    });

    // Buttons on the logged in default screen
    document.getElementById('seeConnectedAccountsButton').addEventListener('click', () => {
        loadHeyReachAccountsInNewTab();
    });
    document.getElementById('disconnectAccountButton').addEventListener('click', () => {
        loadHeyReachAccountsInNewTab();
    });
    document.getElementById('loginLiAccButton').addEventListener('click', () => {
        loadLinkedInInNewTab();
    });
    document.getElementById('linkedInLoginConfirmButton').addEventListener('click', async () => {
        document.getElementById("liLoginLoading").style.display = 'flex';
        document.getElementById("liLoginNotLoading").style.display = 'none';
        document.getElementById("loginErrorMessage").style.display = 'none';
        logInLinkedInAccount()
            .then(() => {
                changeView("loggedInLinkedInAccountView");
                document.getElementById("successLoginMessage").classList.remove("info-message-hide");
                document.getElementById("successLoginMessage").classList.add("info-message");
                setTimeout(() => {
                    document.getElementById("successLoginMessage").classList.remove("info-message");
                    document.getElementById("successLoginMessage").classList.add("info-message-hide");
                }, 2500);
            })
            .catch(err => {
                document.getElementById("loginErrorMessage").style.display = 'block';
                document.getElementById("loginErrorMessage").innerText = err.errorMessage;
            })
            .finally(() => {
                document.getElementById("liLoginLoading").style.display = 'none';
                document.getElementById("liLoginNotLoading").style.display = 'flex';
            });
    });
    document.getElementById('customProxyButton').addEventListener('click', () => {
        document.getElementById("customProxyInput").style.display = "flex";
        document.getElementById("customProxyButton").style.display = "none";
        document.getElementById("cancelCustomProxy").style.display = "flex";
        document.getElementById("countryPickerSection").style.display = 'none';
    });
    document.getElementById("cancelCustomProxy").addEventListener('click', () => {
        document.getElementById("customProxyInput").style.display = "none";
        document.getElementById("customProxyButton").style.display = "flex";
        document.getElementById("cancelCustomProxy").style.display = "none";
        document.getElementById("countryPickerSection").style.display = 'block';
    });

    document.getElementById('loginOtherAccountButton').addEventListener('click', async () => {
        await logoutLinkedIn();
    });

    document.getElementById('changeAccButton').addEventListener('click', async () => {
        await logoutLinkedIn();
    });

    document.getElementById('goToLinkedInButton').addEventListener('click', async () => {
        await loadLinkedInInNewTab();
    });

    document.getElementById('selectWorkspaceConfirmButton').addEventListener('click', async () => {
        goToLogInLinkedInAccountView(true);
    });

    document.getElementById('goBackToWorkspaceSelector').addEventListener('click', async () => {
        goToWorkspaceSelector();
    });


    const supportedCountriesEndpoint = '/LinkedInAccount/GetAllowedProxyCountryCodes';
    makeHeyReachRequest(supportedCountriesEndpoint, {}, {}, "GET")
        .then(supportedCountries => {
            const selectEl = document.getElementById('countrySelect');

            const filteredCountries = ALL_COUNTRIES.filter(country =>
                supportedCountries.result.includes(country.code)
            );

            filteredCountries.forEach(country => {
                const option = document.createElement('option');
                option.value = country.code;
                option.textContent = country.name;
                selectEl.appendChild(option);
            });

            getUserCountryISO().then((countryCode) => {
                selectEl.value = countryCode;
            });
        });
});

const goToLogInLinkedInAccountView = async (areWorkspacesEnabled) => {
    document.getElementById("liLoginNotLoadingW").style.display = "none";
    document.getElementById("liLoginNotLoading").style.display = "flex";
    if(areWorkspacesEnabled){
        sessionStorage.setItem("extensionOrganizationUnits", document.getElementById("workspaceSelector").value);
    }
    const customProxyRequired = await isCustomProxyRequired();
    if (customProxyRequired) {
        document.getElementById("customProxyButton").style.display = 'none';
        document.getElementById("customProxyInput").style.display = 'flex';
        document.getElementById("cancelCustomProxy").style.display = 'none';
        document.getElementById("countryPickerSection").style.display = 'none';
    }
}

const goToWorkspaceSelector = () => {
    document.getElementById("liLoginNotLoadingW").style.display = "flex";
    document.getElementById("liLoginNotLoading").style.display = "none";
    document.getElementById("loginErrorMessage").style.display = 'none';
}
