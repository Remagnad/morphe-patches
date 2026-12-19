.class public final Landroidx/picker3/widget/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic e:Landroid/widget/EditText;

.field public final synthetic h:Landroidx/picker3/widget/SeslColorPicker;


# direct methods
.method public constructor <init>(Landroidx/picker3/widget/SeslColorPicker;Landroid/widget/EditText;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker3/widget/b;->h:Landroidx/picker3/widget/SeslColorPicker;

    iput-object p2, p0, Landroidx/picker3/widget/b;->e:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    iget-object p1, p0, Landroidx/picker3/widget/b;->h:Landroidx/picker3/widget/SeslColorPicker;

    iget-object p0, p0, Landroidx/picker3/widget/b;->e:Landroid/widget/EditText;

    iput-object p0, p1, Landroidx/picker3/widget/SeslColorPicker;->P:Landroid/widget/EditText;

    const/4 p0, 0x1

    iput-boolean p0, p1, Landroidx/picker3/widget/SeslColorPicker;->k:Z

    :cond_0
    return-void
.end method
