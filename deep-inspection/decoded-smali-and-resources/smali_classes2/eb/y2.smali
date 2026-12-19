.class public final synthetic Leb/y2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;I)V
    .locals 0

    iput p2, p0, Leb/y2;->e:I

    iput-object p1, p0, Leb/y2;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget v0, p0, Leb/y2;->e:I

    iget-object p0, p0, Leb/y2;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->y(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;)V

    return-void

    :goto_0
    sget v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->w:I

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;->s:Lbb/q;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lbb/k;

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    const/4 v1, 0x5

    iget-object v0, v0, Lbb/k;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "it.getChildAt(COLOR_PICKER_BUTTON_NUM)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->f(Landroid/view/View;Lhb/i0;)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
