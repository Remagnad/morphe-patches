.class public final synthetic Leb/i3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

.field public final synthetic i:Lbb/s;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lbb/s;I)V
    .locals 0

    iput p3, p0, Leb/i3;->e:I

    iput-object p1, p0, Leb/i3;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    iput-object p2, p0, Leb/i3;->i:Lbb/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget p1, p0, Leb/i3;->e:I

    iget-object v0, p0, Leb/i3;->i:Lbb/s;

    const-string v1, "$binding"

    iget-object p0, p0, Leb/i3;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    const-string v2, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->u:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/u1;->getTitle()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderTitle;->onEditorAction(I)V

    :cond_0
    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->z(Lbb/s;Z)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    sget-object p1, Lhb/y0;->e:Lhb/y0;

    invoke-virtual {p0, p1}, Lhb/i0;->F0(Lhb/y0;)V

    return-void

    :goto_0
    sget p1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->u:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->z(Lbb/s;Z)V

    invoke-virtual {p0}, Leb/u1;->getViewModel()Lhb/i0;

    move-result-object p0

    sget-object p1, Lhb/y0;->h:Lhb/y0;

    invoke-virtual {p0, p1}, Lhb/i0;->F0(Lhb/y0;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
