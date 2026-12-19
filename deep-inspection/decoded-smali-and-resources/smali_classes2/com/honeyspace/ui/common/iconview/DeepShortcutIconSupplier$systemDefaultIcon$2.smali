.class final Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/drawable/BitmapDrawable;
    .locals 2

    .line 2
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;->this$0:Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;->access$getHoneySystemSource$p(Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;)Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/IconSource;->getDefaultIcon()Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier$systemDefaultIcon$2;->invoke()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method
