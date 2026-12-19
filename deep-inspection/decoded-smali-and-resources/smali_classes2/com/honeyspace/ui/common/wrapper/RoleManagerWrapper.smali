.class public final Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

.field private static isDefaultAM:Ljava/lang/Boolean;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->INSTANCE:Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isDefaultAM()Ljava/lang/Boolean;
    .locals 0

    .line 1
    sget-object p0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM:Ljava/lang/Boolean;

    return-object p0
.end method

.method public final isDefaultAM(Landroid/content/Context;)Z
    .locals 3

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object p0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM:Ljava/lang/Boolean;

    const/4 v0, 0x0

    if-nez p0, :cond_1

    .line 3
    new-instance p0, Lcom/samsung/android/app/SemRoleManager;

    invoke-direct {p0, p1}, Lcom/samsung/android/app/SemRoleManager;-><init>(Landroid/content/Context;)V

    const-string p1, "android.app.role.SMS"

    invoke-virtual {p0, p1}, Lcom/samsung/android/app/SemRoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    const-string p1, "it"

    .line 4
    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    if-eqz p1, :cond_0

    .line 5
    sget-object p1, Lcom/honeyspace/sdk/ComponentConstants;->INSTANCE:Lcom/honeyspace/sdk/ComponentConstants;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string v2, "it[0]"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/String;

    const-string v2, "Y29tLmdvb2dsZS5hbmRyb2lkLmFwcHMubWVzc2FnaW5n"

    invoke-virtual {p1, v2, p0}, Lcom/honeyspace/sdk/ComponentConstants;->isEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    .line 6
    sput-object p0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM:Ljava/lang/Boolean;

    .line 7
    :cond_1
    sget-object p0, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM:Ljava/lang/Boolean;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :cond_2
    return v0
.end method

.method public final isDefaultHome(Landroid/content/Context;)Z
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/app/SemRoleManager;

    invoke-direct {p0, p1}, Lcom/samsung/android/app/SemRoleManager;-><init>(Landroid/content/Context;)V

    const-string v0, "android.app.role.HOME"

    invoke-virtual {p0, v0}, Lcom/samsung/android/app/SemRoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public final setDefaultAM(Ljava/lang/Boolean;)V
    .locals 0

    sput-object p1, Lcom/honeyspace/ui/common/wrapper/RoleManagerWrapper;->isDefaultAM:Ljava/lang/Boolean;

    return-void
.end method
