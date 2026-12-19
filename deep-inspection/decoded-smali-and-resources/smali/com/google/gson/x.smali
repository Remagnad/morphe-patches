.class public final enum Lcom/google/gson/x;
.super Lcom/google/gson/y;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "BIG_DECIMAL"

    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/google/gson/y;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Lc8/a;)Ljava/lang/Number;
    .locals 4

    invoke-virtual {p1}, Lc8/a;->p0()Ljava/lang/String;

    move-result-object p0

    :try_start_0
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Landroidx/fragment/app/y;

    const-string v2, "Cannot parse "

    const-string v3, "; at path "

    invoke-static {v2, p0, v3}, Landroid/support/v4/media/e;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lc8/a;->d0(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Landroidx/fragment/app/y;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
