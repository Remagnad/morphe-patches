.class public final synthetic Landroidx/picker/features/composable/widget/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx0/h;


# instance fields
.field public final synthetic e:Lp2/c;


# direct methods
.method public synthetic constructor <init>(Lp2/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/features/composable/widget/a;->e:Lp2/c;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/widget/a;->e:Lp2/c;

    invoke-static {p0}, Landroidx/picker/features/composable/widget/ComposableActionViewHolder;->b(Lp2/c;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
