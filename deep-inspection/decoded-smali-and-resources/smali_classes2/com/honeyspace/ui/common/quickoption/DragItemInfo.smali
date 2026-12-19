.class public final Lcom/honeyspace/ui/common/quickoption/DragItemInfo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/DragItemInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/DragItemInfo$Companion;

.field public static final DEFAULT_ICON_SIZE:I = 0x30


# instance fields
.field private className:Ljava/lang/String;

.field private final dragEvent:Landroid/view/DragEvent;

.field private iconSize:I

.field private id:I

.field private packageName:Ljava/lang/String;

.field private final tag:Ljava/lang/String;

.field private userId:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/DragItemInfo$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/view/DragEvent;)V
    .locals 2

    const-string v0, "dragEvent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->dragEvent:Landroid/view/DragEvent;

    const-string p1, "DragItemView"

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->tag:Ljava/lang/String;

    const/16 p1, 0x30

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->iconSize:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->id:I

    const-string v0, "user"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->userId:I

    const-string v0, "className"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->className:Ljava/lang/String;

    const-string v0, "packageName"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->packageName:Ljava/lang/String;

    const-string v0, "iconsize"

    iget v1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->iconSize:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->iconSize:I

    return-void
.end method


# virtual methods
.method public final getComponentName()Landroid/content/ComponentName;
    .locals 3

    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->className:Ljava/lang/String;

    if-eqz p0, :cond_0

    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_0
    const-string p0, "className"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "packageName"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->iconSize:I

    return p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->id:I

    return p0
.end method

.method public final getIntent()Landroid/content/Intent;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->dragEvent:Landroid/view/DragEvent;

    invoke-virtual {p0}, Landroid/view/DragEvent;->getClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/ClipDescription;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUserId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->userId:I

    return p0
.end method

.method public final setIconSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->iconSize:I

    return-void
.end method

.method public final setId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->id:I

    return-void
.end method

.method public final setUserId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/DragItemInfo;->userId:I

    return-void
.end method
