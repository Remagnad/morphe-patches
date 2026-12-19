.class public final Lg3/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field public final e:I

.field public final h:I

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lg3/c;->e:I

    iput p3, p0, Lg3/c;->h:I

    iput-object p1, p0, Lg3/c;->i:Ljava/lang/String;

    iput-object p4, p0, Lg3/c;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .locals 2

    check-cast p1, Lg3/c;

    const-string v0, "other"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lg3/c;->e:I

    iget v1, p1, Lg3/c;->e:I

    sub-int/2addr v0, v1

    if-nez v0, :cond_0

    iget p0, p0, Lg3/c;->h:I

    iget p1, p1, Lg3/c;->h:I

    sub-int v0, p0, p1

    :cond_0
    return v0
.end method
