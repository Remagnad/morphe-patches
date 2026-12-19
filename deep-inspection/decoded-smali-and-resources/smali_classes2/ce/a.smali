.class public final Lce/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfe/a;


# instance fields
.field public final a:Landroid/content/pm/LauncherApps;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/LauncherApps;

    iput-object p1, p0, Lce/a;->a:Landroid/content/pm/LauncherApps;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;)Lcom/android/systemui/shared/launcher/AppUsageLimitCompat;
    .locals 0

    iget-object p0, p0, Lce/a;->a:Landroid/content/pm/LauncherApps;

    invoke-static {p1}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/android/systemui/shared/launcher/LauncherAppsCompat;->getAppUsageLimit(Landroid/content/pm/LauncherApps;Ljava/lang/String;Landroid/os/UserHandle;)Lcom/android/systemui/shared/launcher/AppUsageLimitCompat;

    move-result-object p0

    return-object p0
.end method
