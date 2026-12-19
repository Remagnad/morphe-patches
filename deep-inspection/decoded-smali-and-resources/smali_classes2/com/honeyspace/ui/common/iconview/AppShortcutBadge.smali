.class public final Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx0/h;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;,
        Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lx0/h;",
        "Lcom/honeyspace/common/log/LogTag;"
    }
.end annotation


# static fields
.field private static final BADGE_ICON_SCALE:F = 0.444f

.field public static final Companion:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$Companion;

.field private static final SMALL_BADGE_ICON_SCALE:F = 0.33f


# instance fields
.field private final badgeType:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

.field private baseIcon:Landroid/graphics/drawable/Drawable;

.field private final context:Landroid/content/Context;

.field private final icon$delegate:Lmm/d;

.field private iconSize:I

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->Companion:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "badgeType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->badgeType:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    const-string p1, "BadgeIconDecorator"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$icon$2;-><init>(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->icon$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$drawSmallIcon(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;Landroid/graphics/Canvas;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->drawSmallIcon(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public static final synthetic access$getBaseIcon$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->baseIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getIconSize$p(Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->iconSize:I

    return p0
.end method

.method private final drawSmallIcon(Landroid/graphics/Canvas;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->badgeType:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->getBadgeIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->iconSize:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->badgeType:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge$BadgeType;->getBadgeScale()F

    move-result v2

    mul-float/2addr v2, v1

    float-to-int v1, v2

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->iconSize:I

    sub-int v2, p0, v1

    sub-int v1, p0, v1

    invoke-virtual {v0, v2, v1, p0, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private final getIcon()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->icon$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/Drawable;

    return-object p0
.end method


# virtual methods
.method public get()Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final get(Landroid/graphics/Bitmap;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->baseIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 10
    :cond_0
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    if-gtz p2, :cond_1

    return-object v0

    .line 11
    :cond_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->baseIcon:Landroid/graphics/drawable/Drawable;

    .line 12
    iput p2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->iconSize:I

    .line 13
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    .locals 3

    const-string v0, "drawable"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->baseIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_0
    if-gtz p2, :cond_1

    return-object p1

    .line 3
    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 4
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x4

    .line 5
    invoke-static {p1, p2, p2, v2}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object p1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, v2}, Lcom/honeyspace/common/utils/BitmapExtensionKt;->copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 6
    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->baseIcon:Landroid/graphics/drawable/Drawable;

    .line 7
    iput p2, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->iconSize:I

    .line 8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->tag:Ljava/lang/String;

    return-object p0
.end method
