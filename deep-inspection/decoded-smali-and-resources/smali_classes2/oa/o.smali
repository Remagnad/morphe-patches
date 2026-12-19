.class public abstract Loa/o;
.super Landroidx/databinding/ViewDataBinding;
.source "SourceFile"


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Landroid/widget/TextView;

.field public h:Ljava/lang/String;

.field public i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Landroidx/databinding/ViewDataBinding;-><init>(Ljava/lang/Object;Landroid/view/View;I)V

    iput-object p3, p0, Loa/o;->e:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public abstract c(Ljava/lang/String;)V
.end method

.method public abstract d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V
.end method
