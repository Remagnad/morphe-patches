.class final Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;
    .locals 8

    .line 2
    new-instance v7, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getDarkMode(Lcom/honeyspace/ui/common/iconview/IconView;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->$context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->icon_minus_button_dark:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    .line 4
    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->$context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->icon_minus_button:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    move-object v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xe

    const/4 v6, 0x0

    move-object v0, v7

    .line 5
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;-><init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FFILkotlin/jvm/internal/f;)V

    return-object v7
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView$minusButton$2;->invoke()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    move-result-object p0

    return-object p0
.end method
