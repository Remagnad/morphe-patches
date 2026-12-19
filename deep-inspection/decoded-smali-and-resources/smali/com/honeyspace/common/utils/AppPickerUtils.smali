.class public final Lcom/honeyspace/common/utils/AppPickerUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

.field private static folderId:I

.field private static folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

.field private static isAppsPicker:Z

.field private static isFolderOpened:Z

.field private static isHomeFolder:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/AppPickerUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic setFolderState$default(Lcom/honeyspace/common/utils/AppPickerUtils;ZILcom/honeyspace/sdk/source/entity/FolderItem;ZILjava/lang/Object;)V
    .locals 1

    and-int/lit8 p6, p5, 0x2

    const/4 v0, 0x0

    if-eqz p6, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_1

    const/4 p3, 0x0

    :cond_1
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_2

    move p4, v0

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/common/utils/AppPickerUtils;->setFolderState(ZILcom/honeyspace/sdk/source/entity/FolderItem;Z)V

    return-void
.end method


# virtual methods
.method public final getFolderId()I
    .locals 0

    sget p0, Lcom/honeyspace/common/utils/AppPickerUtils;->folderId:I

    return p0
.end method

.method public final getFolderItem()Lcom/honeyspace/sdk/source/entity/FolderItem;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    return-object p0
.end method

.method public final isAppsPickerOpened()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/AppPickerUtils;->isAppsPicker:Z

    return p0
.end method

.method public final isFolderOpened()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened:Z

    return p0
.end method

.method public final isHomeFolder()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder:Z

    return p0
.end method

.method public final setAppsPickerState(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/AppPickerUtils;->isAppsPicker:Z

    return-void
.end method

.method public final setFolderState(ZILcom/honeyspace/sdk/source/entity/FolderItem;Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened:Z

    sput p2, Lcom/honeyspace/common/utils/AppPickerUtils;->folderId:I

    sput-object p3, Lcom/honeyspace/common/utils/AppPickerUtils;->folderItem:Lcom/honeyspace/sdk/source/entity/FolderItem;

    sput-boolean p4, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder:Z

    return-void
.end method
