.class public final Lcom/honeyspace/sdk/SemWrapperKt;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final getBuildVersion()I
    .locals 1

    sget v0, Landroid/os/Build$VERSION;->SEM_PLATFORM_INT:I

    return v0
.end method

.method public static final getSemDisplayDeviceType(Landroid/content/res/Configuration;)I
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    return p0
.end method
