.class public final Lkg/b;
.super Lkg/a;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-class v0, Llg/b;

    invoke-direct {p0, v0, p1}, Lkg/a;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()[Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    const/4 p0, 0x0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "basic"

    :cond_0
    return-object p0
.end method

.method public final c()V
    .locals 0

    return-void
.end method

.method public final d(Llg/a;)[Ljava/lang/Object;
    .locals 0

    invoke-static {p1}, Li4/e;->r(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method
