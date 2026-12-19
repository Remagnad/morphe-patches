.class public final Landroidx/fragment/app/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Landroidx/fragment/app/q1;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/q1;Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 0

    iput-object p1, p0, Landroidx/fragment/app/h;->e:Landroidx/fragment/app/q1;

    iput-object p2, p0, Landroidx/fragment/app/h;->h:Landroid/view/View;

    iput-object p3, p0, Landroidx/fragment/app/h;->i:Landroid/graphics/Rect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Landroidx/fragment/app/h;->e:Landroidx/fragment/app/q1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Landroidx/fragment/app/h;->i:Landroid/graphics/Rect;

    iget-object p0, p0, Landroidx/fragment/app/h;->h:Landroid/view/View;

    invoke-static {v0, p0}, Landroidx/fragment/app/q1;->g(Landroid/graphics/Rect;Landroid/view/View;)V

    return-void
.end method
