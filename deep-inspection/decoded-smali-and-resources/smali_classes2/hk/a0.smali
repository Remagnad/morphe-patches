.class public final Lhk/a0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Z

.field public static f:Lhk/a0;


# instance fields
.field public final a:[Ljava/lang/String;

.field public final b:[I

.field public final c:[I

.field public final d:Landroid/telephony/TelephonyManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    invoke-static {}, Lhi/a;->U()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SupportSimPermanentDisable"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lhk/a0;->e:Z

    const/4 v0, 0x0

    sput-object v0, Lhk/a0;->f:Lhk/a0;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "NOT_READY"

    filled-new-array {v0, v0}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lhk/a0;->a:[Ljava/lang/String;

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lhk/a0;->b:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    iput-object v0, p0, Lhk/a0;->c:[I

    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lhk/a0;->d:Landroid/telephony/TelephonyManager;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public static a(Landroid/content/Context;)Lhk/a0;
    .locals 1

    sget-object v0, Lhk/a0;->f:Lhk/a0;

    if-nez v0, :cond_0

    new-instance v0, Lhk/a0;

    invoke-direct {v0, p0}, Lhk/a0;-><init>(Landroid/content/Context;)V

    sput-object v0, Lhk/a0;->f:Lhk/a0;

    :cond_0
    sget-object p0, Lhk/a0;->f:Lhk/a0;

    return-object p0
.end method

.method public static c()Z
    .locals 2

    sget-object v0, Lk9/c;->p:Lbk/b;

    if-nez v0, :cond_0

    new-instance v0, Lbk/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lbk/b;-><init>(I)V

    sput-object v0, Lk9/c;->p:Lbk/b;

    :cond_0
    sget-object v0, Lk9/c;->p:Lbk/b;

    iget-object v0, v0, Lbk/b;->h:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lhi/a;->n(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "PERM_DISABLED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static e()Z
    .locals 1

    sget-boolean v0, Lhk/a0;->e:Z

    return v0
.end method


# virtual methods
.method public final b()V
    .locals 4

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lhk/a0;->b:[I

    aget v2, v1, v0

    iget-object v3, p0, Lhk/a0;->c:[I

    aput v2, v3, v0

    iget-object v2, p0, Lhk/a0;->d:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v0}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final d()Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_2

    iget-object v3, p0, Lhk/a0;->b:[I

    aget v3, v3, v1

    if-eq v3, v2, :cond_1

    const/4 v2, 0x3

    if-eq v3, v2, :cond_1

    const/4 v2, 0x7

    if-ne v3, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method
