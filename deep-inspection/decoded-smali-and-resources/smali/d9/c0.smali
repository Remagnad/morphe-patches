.class public abstract Ld9/c0;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic k:I


# instance fields
.field public final e:Landroid/widget/ImageView;

.field public final h:Landroid/widget/LinearLayout;

.field public final i:Landroid/widget/TextView;

.field public j:Lu9/c;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Ld9/c0;->e:Landroid/widget/ImageView;

    iput-object p4, p0, Ld9/c0;->h:Landroid/widget/LinearLayout;

    iput-object p5, p0, Ld9/c0;->i:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public abstract c(Lu9/c;)V
.end method
