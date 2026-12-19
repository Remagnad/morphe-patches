.class public abstract Lq/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lt/h;


# instance fields
.field public final e:Lq/k;

.field public h:Landroidx/fragment/app/n0;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lq/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lq/j;->e:Lq/k;

    new-instance p2, Landroidx/fragment/app/n0;

    invoke-direct {p2, p1}, Landroidx/fragment/app/n0;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lq/j;->h:Landroidx/fragment/app/n0;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 5

    iget-object p0, p0, Lq/j;->h:Landroidx/fragment/app/n0;

    sget-object v0, Lt/g;->a:Landroid/support/v4/media/n;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lt/g;->a()Lt/c;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    if-eqz p0, :cond_3

    iget v3, p0, Landroidx/fragment/app/n0;->e:I

    if-eqz v3, :cond_0

    iget v4, v0, Lt/c;->b:I

    if-gt v3, v4, :cond_0

    iget-object v4, v0, Lt/c;->a:Lt/e;

    invoke-virtual {v4, v3}, Lt/e;->s(I)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    iget v3, v2, Landroidx/fragment/app/n0;->e:I

    iget v4, p0, Landroidx/fragment/app/n0;->e:I

    if-ge v3, v4, :cond_2

    :goto_2
    move-object v2, p0

    :cond_2
    const/4 v3, 0x0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object p0, v3

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    move-object v1, v2

    :cond_4
    if-eqz v1, :cond_5

    iget-object p0, v1, Landroidx/fragment/app/n0;->h:Ljava/lang/Object;

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Reading a state that was created after the snapshot was taken or in a snapshot that has not yet been applied"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lq/j;->h:Landroidx/fragment/app/n0;

    invoke-static {}, Lt/g;->a()Lt/c;

    move-result-object v1

    const-string v2, "r"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    if-eqz v0, :cond_3

    iget v4, v0, Landroidx/fragment/app/n0;->e:I

    if-eqz v4, :cond_0

    iget v5, v1, Lt/c;->b:I

    if-gt v4, v5, :cond_0

    iget-object v5, v1, Lt/c;->a:Lt/e;

    invoke-virtual {v5, v4}, Lt/e;->s(I)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_2

    if-nez v3, :cond_1

    goto :goto_2

    :cond_1
    iget v4, v3, Landroidx/fragment/app/n0;->e:I

    iget v5, v0, Landroidx/fragment/app/n0;->e:I

    if-ge v4, v5, :cond_2

    :goto_2
    move-object v3, v0

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v0, v4

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    move-object v2, v3

    :cond_4
    if-eqz v2, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MutableState(value="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Landroidx/fragment/app/n0;->h:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Reading a state that was created after the snapshot was taken or in a snapshot that has not yet been applied"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
