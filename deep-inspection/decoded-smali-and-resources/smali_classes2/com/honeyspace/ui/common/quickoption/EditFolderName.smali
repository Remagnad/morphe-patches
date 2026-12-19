.class public final Lcom/honeyspace/ui/common/quickoption/EditFolderName;
.super Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;,
        Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;

.field private static final EDIT_FOLDER_NAME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;


# instance fields
.field private mFocusCallback:Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->Companion:Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion$EDIT_FOLDER_NAME$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion$EDIT_FOLDER_NAME$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->EDIT_FOLDER_NAME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 6

    .line 2
    sget v1, Lcom/honeyspace/ui/common/R$drawable;->quick_option_ic_edit_folder_name:I

    .line 3
    sget v2, Lcom/honeyspace/ui/common/R$string;->quick_option_edit_folder_name:I

    move-object v0, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p3

    .line 4
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;-><init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/EditFolderName;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public static final synthetic access$getEDIT_FOLDER_NAME$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->EDIT_FOLDER_NAME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->onClick(Landroid/view/View;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->mFocusCallback:Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;->changeToEditMode()V

    :cond_0
    return-void
.end method

.method public final setFocusCallback(Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;)V
    .locals 1

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->mFocusCallback:Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;

    return-void
.end method
