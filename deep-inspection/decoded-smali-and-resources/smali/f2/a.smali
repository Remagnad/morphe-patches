.class public final Lf2/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/features/composable/custom/CustomStrategy;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/features/composable/custom/CustomStrategy;I)V
    .locals 0

    iput p2, p0, Lf2/a;->e:I

    iput-object p1, p0, Lf2/a;->h:Landroidx/picker/features/composable/custom/CustomStrategy;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lf2/a;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lf2/a;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 2
    :goto_0
    invoke-virtual {p0}, Lf2/a;->invoke()Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/util/List;
    .locals 1

    iget v0, p0, Lf2/a;->e:I

    iget-object p0, p0, Lf2/a;->h:Landroidx/picker/features/composable/custom/CustomStrategy;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 3
    :pswitch_0
    invoke-virtual {p0}, Landroidx/picker/features/composable/custom/CustomStrategy;->getCustomFrameList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 4
    :goto_0
    invoke-static {}, Landroidx/picker/features/composable/widget/d;->values()[Landroidx/picker/features/composable/widget/d;

    move-result-object v0

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Landroidx/picker/features/composable/custom/CustomStrategy;->access$getCustomWidgetList(Landroidx/picker/features/composable/custom/CustomStrategy;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v0}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
