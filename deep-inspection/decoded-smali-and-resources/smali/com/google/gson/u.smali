.class public final enum Lcom/google/gson/u;
.super Lcom/google/gson/y;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "DOUBLE"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/google/gson/y;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Lc8/a;)Ljava/lang/Number;
    .locals 0

    invoke-virtual {p1}, Lc8/a;->i0()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method
