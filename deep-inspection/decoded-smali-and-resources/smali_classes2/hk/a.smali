.class public final Lhk/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile e:Lhk/a;


# instance fields
.field public a:Landroid/view/accessibility/AccessibilityManager;

.field public b:Z

.field public c:Z

.field public final d:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhk/a;->d:Landroid/content/Context;

    const-string v0, "accessibility"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, p0, Lhk/a;->a:Landroid/view/accessibility/AccessibilityManager;

    invoke-static {v0}, Lhi/a;->Q0(Landroid/view/accessibility/AccessibilityManager;)Z

    move-result v0

    iput-boolean v0, p0, Lhk/a;->b:Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "enabled_accessibility_services"

    invoke-static {p1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "com.samsung.accessibility.universalswitch.UniversalSwitchService"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lhk/a;->c:Z

    const-string p0, "Edge.AccessibilityUtils"

    const-string p1, "AccessibilityUtils instance create!!"

    invoke-static {p0, p1}, Lcom/samsung/android/util/SemLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static a(Landroid/content/Context;)Lhk/a;
    .locals 2

    sget-object v0, Lhk/a;->e:Lhk/a;

    if-nez v0, :cond_1

    const-class v0, Lhk/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lhk/a;->e:Lhk/a;

    if-nez v1, :cond_0

    new-instance v1, Lhk/a;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lhk/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lhk/a;->e:Lhk/a;

    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lhk/a;->e:Lhk/a;

    return-object p0
.end method
