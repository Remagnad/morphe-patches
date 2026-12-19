.class public final Lq7/z;
.super Lq7/x;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final e:Ljava/lang/Object;

.field public final h:I


# direct methods
.method public constructor <init>(ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Lq7/x;-><init>()V

    iput-object p2, p0, Lq7/z;->e:Ljava/lang/Object;

    iput p1, p0, Lq7/z;->h:I

    const-string p0, "count"

    invoke-static {p1, p0}, Lk9/c;->i(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Lq7/z;->h:I

    return p0
.end method

.method public final b()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lq7/z;->e:Ljava/lang/Object;

    return-object p0
.end method
