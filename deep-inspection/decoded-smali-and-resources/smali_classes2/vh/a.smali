.class public final synthetic Lvh/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lvh/b;


# direct methods
.method public synthetic constructor <init>(Lvh/b;I)V
    .locals 0

    iput p2, p0, Lvh/a;->e:I

    iput-object p1, p0, Lvh/a;->h:Lvh/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Lvh/a;->e:I

    iget-object p0, p0, Lvh/a;->h:Lvh/b;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lvh/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lvh/b;->b:Landroid/net/Uri;

    invoke-static {v0, v1}, Lhi/a;->x(Landroid/content/Context;Landroid/net/Uri;)Lrh/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    return-void

    :goto_0
    iget-object v0, p0, Lvh/b;->a:Landroid/content/Context;

    iget-object v1, p0, Lvh/b;->b:Landroid/net/Uri;

    invoke-static {v0, v1}, Lhi/a;->x(Landroid/content/Context;Landroid/net/Uri;)Lrh/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/LiveData;->postValue(Ljava/lang/Object;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onActive: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CommandLiveDataImpl"

    invoke-static {v0, p0}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
