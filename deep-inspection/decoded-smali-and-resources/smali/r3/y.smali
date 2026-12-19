.class public abstract Lr3/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Landroidx/appcompat/widget/d4;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lr3/d0;

    invoke-direct {v0}, Lr3/d0;-><init>()V

    new-instance v0, Landroidx/appcompat/widget/d4;

    const/4 v1, 0x6

    const-class v2, Ljava/lang/Float;

    const-string v3, "translationAlpha"

    invoke-direct {v0, v2, v3, v1}, Landroidx/appcompat/widget/d4;-><init>(Ljava/lang/Class;Ljava/lang/String;I)V

    sput-object v0, Lr3/y;->a:Landroidx/appcompat/widget/d4;

    new-instance v0, Landroidx/appcompat/widget/d4;

    const/4 v1, 0x7

    const-class v2, Landroid/graphics/Rect;

    const-string v3, "clipBounds"

    invoke-direct {v0, v2, v3, v1}, Landroidx/appcompat/widget/d4;-><init>(Ljava/lang/Class;Ljava/lang/String;I)V

    return-void
.end method
