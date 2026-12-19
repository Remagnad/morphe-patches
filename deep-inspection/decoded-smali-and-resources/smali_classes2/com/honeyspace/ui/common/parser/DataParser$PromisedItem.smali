.class public final Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/DataParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PromisedItem"
.end annotation


# instance fields
.field private className:Ljava/lang/String;

.field private icon:Landroid/graphics/Bitmap;

.field private isValid:Z

.field private state:Lcom/honeyspace/sdk/source/entity/IconState;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->state:Lcom/honeyspace/sdk/source/entity/IconState;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->copy(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final flattenToShortString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ComponentName(packageNam\u2026\").flattenToShortString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final getClassName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    return-object p0
.end method

.method public final getIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getState()Lcom/honeyspace/sdk/source/entity/IconState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->state:Lcom/honeyspace/sdk/source/entity/IconState;

    return-object p0
.end method

.method public final getTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->title:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    :goto_0
    return p0
.end method

.method public final isValid()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid:Z

    return p0
.end method

.method public final setClassName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    return-void
.end method

.method public final setIcon(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->icon:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setState(Lcom/honeyspace/sdk/source/entity/IconState;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->state:Lcom/honeyspace/sdk/source/entity/IconState;

    return-void
.end method

.method public final setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->title:Ljava/lang/String;

    return-void
.end method

.method public final setValid(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->isValid:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/DataParser$PromisedItem;->className:Ljava/lang/String;

    const-string v0, "PromisedItem(className="

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
