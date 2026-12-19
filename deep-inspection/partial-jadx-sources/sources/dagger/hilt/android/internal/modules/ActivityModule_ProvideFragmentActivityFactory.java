package dagger.hilt.android.internal.modules;

import android.app.Activity;
import androidx.fragment.app.d0;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityModule_ProvideFragmentActivityFactory implements Factory<d0> {
    private final Provider<Activity> activityProvider;

    public ActivityModule_ProvideFragmentActivityFactory(Provider<Activity> provider) {
        this.activityProvider = provider;
    }

    public static ActivityModule_ProvideFragmentActivityFactory create(Provider<Activity> provider) {
        return new ActivityModule_ProvideFragmentActivityFactory(provider);
    }

    public static d0 provideFragmentActivity(Activity activity) {
        return (d0) Preconditions.checkNotNullFromProvides(ActivityModule.provideFragmentActivity(activity));
    }

    @Override // javax.inject.Provider
    public d0 get() {
        return provideFragmentActivity(this.activityProvider.get());
    }
}
