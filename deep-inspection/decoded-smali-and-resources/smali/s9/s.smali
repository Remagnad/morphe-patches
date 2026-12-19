.class public final Ls9/s;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lc9/w0;


# direct methods
.method public synthetic constructor <init>(Lc9/w0;I)V
    .locals 0

    iput p2, p0, Ls9/s;->e:I

    iput-object p1, p0, Ls9/s;->h:Lc9/w0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/s;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Ls9/s;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Ls9/s;->invoke()V

    return-object v0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Ls9/s;->invoke()V

    return-object v0

    .line 4
    :goto_0
    invoke-virtual {p0}, Ls9/s;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget v0, p0, Ls9/s;->e:I

    const-string v1, "306"

    const-string v2, "305"

    iget-object p0, p0, Ls9/s;->h:Lc9/w0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 5
    :pswitch_0
    sget-object v0, Li9/c;->e:Li9/c;

    .line 6
    iget-object v1, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 7
    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 8
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, p0, v1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 10
    :pswitch_1
    sget-object v0, Li9/c;->e:Li9/c;

    .line 11
    iget-object v2, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 12
    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 13
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p0, v2}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 15
    :pswitch_2
    sget-object v0, Li9/c;->e:Li9/c;

    .line 16
    iget-object v1, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 17
    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 18
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, p0, v1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    .line 20
    :goto_0
    sget-object v0, Li9/c;->e:Li9/c;

    .line 21
    iget-object v2, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 22
    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    .line 23
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    .line 24
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, p0, v2}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
