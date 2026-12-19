.class public final enum Lcom/google/gson/v;
.super Lcom/google/gson/y;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "LAZILY_PARSED_NUMBER"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/google/gson/y;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final a(Lc8/a;)Ljava/lang/Number;
    .locals 0

    new-instance p0, Lcom/google/gson/internal/g;

    invoke-virtual {p1}, Lc8/a;->p0()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/gson/internal/g;-><init>(Ljava/lang/String;)V

    return-object p0
.end method
