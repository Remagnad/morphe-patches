.class public final Lf9/w0;
.super Lf9/c1;
.source "SourceFile"


# instance fields
.field public final synthetic p:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lf9/w0;->p:I

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, v0}, Lf9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    iput p2, p0, Lf9/w0;->p:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    .line 4
    invoke-direct {p0, p1}, Lf9/c1;-><init>(Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    invoke-direct {p0, p1}, Lf9/c1;-><init>(Ljava/lang/String;)V

    .line 6
    iput-object p1, p0, Lf9/c1;->d:Ljava/lang/String;

    return-void

    .line 7
    :cond_1
    invoke-direct {p0, p1}, Lf9/c1;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lf9/w0;->p:I

    .line 2
    invoke-direct {p0, p1}, Lf9/c1;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p2

    .line 3
    :goto_0
    iput-object p1, p0, Lf9/c1;->d:Ljava/lang/String;

    return-void
.end method
