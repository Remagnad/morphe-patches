.class final Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;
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

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;
    .locals 17

    move-object/from16 v0, p0

    .line 2
    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getOpenThemeDataSource(Lcom/honeyspace/ui/common/iconview/IconView;)Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->isDefaultTheme()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getButtonBgDrawable(Lcom/honeyspace/ui/common/iconview/IconView;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->$context:Landroid/content/Context;

    sget v3, Lcom/honeyspace/ui/common/R$color;->check_selected_color:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 4
    :cond_0
    new-instance v1, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    .line 5
    new-instance v4, Landroid/graphics/drawable/LayerDrawable;

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/graphics/drawable/Drawable;

    iget-object v3, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getButtonBgDrawable(Lcom/honeyspace/ui/common/iconview/IconView;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    iget-object v0, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getButtonIconDrawable(Lcom/honeyspace/ui/common/iconview/IconView;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v2, v3

    invoke-direct {v4, v2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xa

    const/4 v9, 0x0

    move-object v3, v1

    .line 6
    invoke-direct/range {v3 .. v9}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;-><init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FFILkotlin/jvm/internal/f;)V

    goto :goto_0

    .line 7
    :cond_1
    new-instance v1, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    iget-object v0, v0, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->this$0:Lcom/honeyspace/ui/common/iconview/IconView;

    sget v2, Lcom/honeyspace/ui/common/R$drawable;->check_selected_image:I

    invoke-static {v0, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->access$getResourceDrawable(Lcom/honeyspace/ui/common/iconview/IconView;I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0xa

    const/16 v16, 0x0

    move-object v10, v1

    invoke-direct/range {v10 .. v16}, Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;-><init>(Landroid/graphics/drawable/Drawable;Landroid/animation/ObjectAnimator;FFILkotlin/jvm/internal/f;)V

    :goto_0
    return-object v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView$checkBoxSelected$2;->invoke()Lcom/honeyspace/ui/common/iconview/IconView$DrawableProperty;

    move-result-object p0

    return-object p0
.end method
