.class public final Landroidx/dynamicanimation/animation/f;
.super Landroidx/dynamicanimation/animation/o;
.source "SourceFile"


# instance fields
.field public final synthetic a:Landroidx/dynamicanimation/animation/p;


# direct methods
.method public constructor <init>(Landroidx/dynamicanimation/animation/p;)V
    .locals 0

    iput-object p1, p0, Landroidx/dynamicanimation/animation/f;->a:Landroidx/dynamicanimation/animation/p;

    const-string p1, "FloatValueHolder"

    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getValue(Ljava/lang/Object;)F
    .locals 0

    iget-object p0, p0, Landroidx/dynamicanimation/animation/f;->a:Landroidx/dynamicanimation/animation/p;

    iget p0, p0, Landroidx/dynamicanimation/animation/p;->a:F

    return p0
.end method

.method public final setValue(Ljava/lang/Object;F)V
    .locals 0

    iget-object p0, p0, Landroidx/dynamicanimation/animation/f;->a:Landroidx/dynamicanimation/animation/p;

    iput p2, p0, Landroidx/dynamicanimation/animation/p;->a:F

    return-void
.end method
