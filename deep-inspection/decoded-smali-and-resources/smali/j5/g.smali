.class public Lj5/g;
.super Ll5/b;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lj5/i;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ll5/b;-><init>(Lj5/i;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lj5/i;Ljava/lang/String;Ljava/lang/NumberFormatException;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Ll5/b;-><init>(Lj5/i;Ljava/lang/String;Ljava/lang/NumberFormatException;)V

    return-void
.end method


# virtual methods
.method public final getMessage()Ljava/lang/String;
    .locals 0

    invoke-super {p0}, Ll5/b;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
