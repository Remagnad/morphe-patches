.class public final Lcom/honeyspace/ui/common/util/ColorMaker$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/util/ColorMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/ColorMaker$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final makeColorTintColorFilter(IF)Landroid/graphics/ColorFilter;
    .locals 2

    new-instance p0, Landroid/graphics/LightingColorFilter;

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Lr0/a;->d(FII)I

    move-result v0

    invoke-static {p2, v1, p1}, Lr0/a;->d(FII)I

    move-result p1

    invoke-direct {p0, v0, p1}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    return-object p0
.end method
