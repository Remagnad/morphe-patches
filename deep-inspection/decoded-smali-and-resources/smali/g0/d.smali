.class public final Lg0/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/util/HashSet;

.field public b:I

.field public c:Z

.field public final d:Lg0/e;

.field public final e:Lg0/c;

.field public f:Lg0/d;

.field public g:I

.field public h:I

.field public i:Le0/i;


# direct methods
.method public constructor <init>(Lg0/e;Lg0/c;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lg0/d;->a:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput v0, p0, Lg0/d;->g:I

    const/high16 v0, -0x80000000

    iput v0, p0, Lg0/d;->h:I

    iput-object p1, p0, Lg0/d;->d:Lg0/e;

    iput-object p2, p0, Lg0/d;->e:Lg0/c;

    return-void
.end method


# virtual methods
.method public final a(Lg0/d;II)V
    .locals 1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lg0/d;->g()V

    return-void

    :cond_0
    iput-object p1, p0, Lg0/d;->f:Lg0/d;

    iget-object v0, p1, Lg0/d;->a:Ljava/util/HashSet;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p1, Lg0/d;->a:Ljava/util/HashSet;

    :cond_1
    iget-object p1, p0, Lg0/d;->f:Lg0/d;

    iget-object p1, p1, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    iput p2, p0, Lg0/d;->g:I

    iput p3, p0, Lg0/d;->h:I

    return-void
.end method

.method public final b(ILh0/m;Ljava/util/ArrayList;)V
    .locals 1

    iget-object p0, p0, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg0/d;

    iget-object v0, v0, Lg0/d;->d:Lg0/e;

    invoke-static {v0, p1, p3, p2}, Lk9/c;->t(Lg0/e;ILjava/util/ArrayList;Lh0/m;)Lh0/m;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final c()I
    .locals 1

    iget-boolean v0, p0, Lg0/d;->c:Z

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget p0, p0, Lg0/d;->b:I

    return p0
.end method

.method public final d()I
    .locals 3

    iget-object v0, p0, Lg0/d;->d:Lg0/e;

    iget v0, v0, Lg0/e;->f0:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget v0, p0, Lg0/d;->h:I

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_1

    iget-object v2, p0, Lg0/d;->f:Lg0/d;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lg0/d;->d:Lg0/e;

    iget v2, v2, Lg0/e;->f0:I

    if-ne v2, v1, :cond_1

    return v0

    :cond_1
    iget p0, p0, Lg0/d;->g:I

    return p0
.end method

.method public final e()Z
    .locals 4

    iget-object p0, p0, Lg0/d;->a:Ljava/util/HashSet;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg0/d;

    iget-object v2, v1, Lg0/d;->e:Lg0/c;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    iget-object v1, v1, Lg0/d;->d:Lg0/e;

    packed-switch v3, :pswitch_data_0

    new-instance p0, Ljava/lang/AssertionError;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0

    :pswitch_0
    iget-object v1, v1, Lg0/e;->I:Lg0/d;

    goto :goto_0

    :pswitch_1
    iget-object v1, v1, Lg0/e;->H:Lg0/d;

    goto :goto_0

    :pswitch_2
    iget-object v1, v1, Lg0/e;->K:Lg0/d;

    goto :goto_0

    :pswitch_3
    iget-object v1, v1, Lg0/e;->J:Lg0/d;

    goto :goto_0

    :pswitch_4
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v1}, Lg0/d;->f()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method public final f()Z
    .locals 0

    iget-object p0, p0, Lg0/d;->f:Lg0/d;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final g()V
    .locals 2

    iget-object v0, p0, Lg0/d;->f:Lg0/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg0/d;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lg0/d;->f:Lg0/d;

    iget-object v0, v0, Lg0/d;->a:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lg0/d;->f:Lg0/d;

    iput-object v1, v0, Lg0/d;->a:Ljava/util/HashSet;

    :cond_0
    iput-object v1, p0, Lg0/d;->a:Ljava/util/HashSet;

    iput-object v1, p0, Lg0/d;->f:Lg0/d;

    const/4 v0, 0x0

    iput v0, p0, Lg0/d;->g:I

    const/high16 v1, -0x80000000

    iput v1, p0, Lg0/d;->h:I

    iput-boolean v0, p0, Lg0/d;->c:Z

    iput v0, p0, Lg0/d;->b:I

    return-void
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, Lg0/d;->i:Le0/i;

    if-nez v0, :cond_0

    new-instance v0, Le0/i;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Le0/i;-><init>(I)V

    iput-object v0, p0, Lg0/d;->i:Le0/i;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Le0/i;->c()V

    :goto_0
    return-void
.end method

.method public final i(I)V
    .locals 0

    iput p1, p0, Lg0/d;->b:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg0/d;->c:Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lg0/d;->d:Lg0/e;

    iget-object v1, v1, Lg0/e;->g0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lg0/d;->e:Lg0/c;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
