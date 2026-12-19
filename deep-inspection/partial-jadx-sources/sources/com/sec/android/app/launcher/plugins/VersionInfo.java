package com.sec.android.app.launcher.plugins;

import android.util.ArrayMap;
import com.sec.android.app.launcher.plugins.annotations.Dependencies;
import com.sec.android.app.launcher.plugins.annotations.DependsOn;
import com.sec.android.app.launcher.plugins.annotations.ProvidesInterface;
import com.sec.android.app.launcher.plugins.annotations.Requirements;
import com.sec.android.app.launcher.plugins.annotations.Requires;
import java.util.function.BiConsumer;

/* JADX INFO: loaded from: classes2.dex */
public class VersionInfo {
    private Class<?> mDefault;
    private final ArrayMap<Class<?>, Version> mVersions = new ArrayMap<>();

    public static class Version {
        private final boolean mRequired;
        private final int mVersion;

        public Version(int i6, boolean z2) {
            this.mVersion = i6;
            this.mRequired = z2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Version createVersion(Class<?> cls) {
        ProvidesInterface providesInterface = (ProvidesInterface) cls.getDeclaredAnnotation(ProvidesInterface.class);
        if (providesInterface != null) {
            return new Version(providesInterface.version(), false);
        }
        return null;
    }

    public VersionInfo addClass(Class<?> cls) {
        if (this.mDefault == null) {
            this.mDefault = cls;
        }
        addClass(cls, false);
        return this;
    }

    public void checkVersion(VersionInfo versionInfo) {
        final ArrayMap arrayMap = new ArrayMap(this.mVersions);
        versionInfo.mVersions.forEach(new BiConsumer<Class<?>, Version>() { // from class: com.sec.android.app.launcher.plugins.VersionInfo.1
            @Override // java.util.function.BiConsumer
            public void accept(Class<?> cls, Version version) {
                Version versionCreateVersion = (Version) arrayMap.remove(cls);
                if (versionCreateVersion == null) {
                    versionCreateVersion = VersionInfo.this.createVersion(cls);
                }
                if (versionCreateVersion == null || versionCreateVersion.mVersion == version.mVersion) {
                } else {
                    throw new InvalidVersionException(cls, versionCreateVersion.mVersion < version.mVersion, versionCreateVersion.mVersion, version.mVersion);
                }
            }
        });
        arrayMap.forEach(new BiConsumer<Class<?>, Version>() { // from class: com.sec.android.app.launcher.plugins.VersionInfo.2
            @Override // java.util.function.BiConsumer
            public void accept(Class<?> cls, Version version) {
                boolean unused = version.mRequired;
            }
        });
    }

    public int getDefaultVersion() {
        return this.mVersions.get(this.mDefault).mVersion;
    }

    public <T> boolean hasClass(Class<T> cls) {
        return this.mVersions.containsKey(cls);
    }

    public boolean hasVersionInfo() {
        return !this.mVersions.isEmpty();
    }

    public static class InvalidVersionException extends RuntimeException {
        private final boolean mTooNew;

        public InvalidVersionException(String str, boolean z2) {
            super(str);
            this.mTooNew = z2;
        }

        public boolean isTooNew() {
            return this.mTooNew;
        }

        public InvalidVersionException(Class<?> cls, boolean z2, int i6, int i10) {
            super(cls.getSimpleName() + " expected version " + i6 + " but had " + i10);
            this.mTooNew = z2;
        }
    }

    private void addClass(Class<?> cls, boolean z2) {
        if (this.mVersions.containsKey(cls)) {
            return;
        }
        ProvidesInterface providesInterface = (ProvidesInterface) cls.getDeclaredAnnotation(ProvidesInterface.class);
        if (providesInterface != null) {
            this.mVersions.put(cls, new Version(providesInterface.version(), true));
        }
        Requires requires = (Requires) cls.getDeclaredAnnotation(Requires.class);
        if (requires != null) {
            this.mVersions.put(requires.target(), new Version(requires.version(), z2));
        }
        Requirements requirements = (Requirements) cls.getDeclaredAnnotation(Requirements.class);
        if (requirements != null) {
            for (Requires requires2 : requirements.value()) {
                this.mVersions.put(requires2.target(), new Version(requires2.version(), z2));
            }
        }
        DependsOn dependsOn = (DependsOn) cls.getDeclaredAnnotation(DependsOn.class);
        if (dependsOn != null) {
            addClass(dependsOn.target(), true);
        }
        Dependencies dependencies = (Dependencies) cls.getDeclaredAnnotation(Dependencies.class);
        if (dependencies != null) {
            for (DependsOn dependsOn2 : dependencies.value()) {
                addClass(dependsOn2.target(), true);
            }
        }
    }
}
