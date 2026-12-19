.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setEditFolderName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeToEditMode()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-static {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->access$getTitleView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "titleView"

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;->this$0:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->access$getTitleView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->performRequest()V

    return-void

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
