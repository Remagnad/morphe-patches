.class final Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;->this$0:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/Point;
    .locals 4

    .line 2
    new-instance v0, Landroid/graphics/Point;

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;->this$0:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$fraction;->icon_padding_x:I

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableWidth()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 4
    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;->this$0:Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;

    sget v2, Lcom/honeyspace/ui/common/R$fraction;->icon_padding_y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableHeight()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    .line 5
    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo$phoneIconPadding$2;->invoke()Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method
