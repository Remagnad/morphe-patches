.class public final Leb/b1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Leb/h1;


# direct methods
.method public synthetic constructor <init>(Leb/h1;I)V
    .locals 0

    iput p2, p0, Leb/b1;->e:I

    iput-object p1, p0, Leb/b1;->h:Leb/h1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 3

    iget v0, p0, Leb/b1;->e:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    iget-object p0, p0, Leb/b1;->h:Leb/h1;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :goto_0
    invoke-static {p0, p1, v2, v1}, Leb/o0;->D(Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;ZI)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Leb/b1;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/b1;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object p0, p0, Leb/b1;->h:Leb/h1;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Leb/h1;->G()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->c()V

    :goto_0
    return-object v0

    :goto_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p1}, Leb/b1;->a(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
