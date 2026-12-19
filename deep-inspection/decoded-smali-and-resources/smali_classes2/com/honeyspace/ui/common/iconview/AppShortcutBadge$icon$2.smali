.class final Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/drawable/BitmapDrawable;
    .locals 6

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 4
    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getBaseIcon$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v3}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)I

    move-result v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v4}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 5
    :cond_0
    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getBaseIcon$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 6
    :cond_1
    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {v2, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$drawSmallIcon(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;Landroid/graphics/Canvas;)V

    .line 7
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->this$0:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->access$getContext$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;->invoke()Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method
