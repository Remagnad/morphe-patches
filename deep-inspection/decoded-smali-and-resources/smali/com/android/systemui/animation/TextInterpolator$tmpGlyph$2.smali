.class final Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/animation/TextInterpolator;-><init>(Landroid/text/Layout;Lcom/android/systemui/animation/TypefaceVariantCache;Ljava/lang/Integer;)V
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


# static fields
.field public static final INSTANCE:Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;

    invoke-direct {v0}, Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;-><init>()V

    sput-object v0, Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;->INSTANCE:Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;
    .locals 0

    .line 1
    new-instance p0, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    invoke-direct {p0}, Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;-><init>()V

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/android/systemui/animation/TextInterpolator$tmpGlyph$2;->invoke()Lcom/android/systemui/animation/TextInterpolator$MutablePositionedGlyph;

    move-result-object p0

    return-object p0
.end method
