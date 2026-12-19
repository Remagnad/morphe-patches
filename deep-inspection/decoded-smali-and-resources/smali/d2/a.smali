.class public final Ld2/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ld2/b;


# direct methods
.method public synthetic constructor <init>(Ld2/b;I)V
    .locals 0

    iput p2, p0, Ld2/a;->e:I

    iput-object p1, p0, Ld2/a;->h:Ld2/b;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Ld2/a;->e:I

    iget-object p0, p0, Ld2/a;->h:Ld2/b;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Ld2/b;->b:Li2/d;

    const-string v1, "factory"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "packageManagerHelper"

    iget-object p0, p0, Ld2/b;->a:Lk2/f;

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ll2/e;

    invoke-direct {v1, v0, p0}, Ll2/e;-><init>(Li2/d;Lk2/f;)V

    return-object v1

    :pswitch_1
    new-instance v0, Lq2/a;

    iget-object p0, p0, Ld2/b;->b:Li2/d;

    invoke-direct {v0, p0}, Lq2/a;-><init>(Li2/d;)V

    return-object v0

    :goto_0
    new-instance v0, Lq2/b;

    iget-object v1, p0, Ld2/b;->c:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll2/d;

    iget-object p0, p0, Ld2/b;->d:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lm2/e;

    invoke-direct {v0, v1, p0}, Lq2/b;-><init>(Ll2/d;Lm2/e;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
