.class public interface abstract Lcom/sec/android/app/launcher/plugins/PluginInitializer;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getAllowlistedPlugins(Landroid/content/Context;)[Ljava/lang/String;
.end method

.method public abstract getBgLooper()Landroid/os/Looper;
.end method

.method public getPermissionAllowlistedPlugins(Landroid/content/Context;)[Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public abstract getPluginEnabler(Landroid/content/Context;)Lcom/sec/android/app/launcher/plugins/PluginEnabler;
.end method

.method public abstract handleWtfs()V
.end method

.method public abstract onPluginManagerInit()V
.end method
