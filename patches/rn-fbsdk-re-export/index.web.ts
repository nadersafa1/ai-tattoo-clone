export const AppEventsLogger = {
  getAnonymousID: () => Promise.resolve(""),
};

export const Settings = {
  setAdvertiserTrackingEnabled: (_enabled: boolean) => Promise.resolve(false),
};
