.class public abstract Ld9/d1;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Landroid/widget/RelativeLayout;

.field public final h:Landroid/widget/TextView;

.field public i:Lu9/c;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/RelativeLayout;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/d1;->e:Landroid/widget/RelativeLayout;

    iput-object p4, p0, Ld9/d1;->h:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public abstract c(Lu9/c;)V
.end method
