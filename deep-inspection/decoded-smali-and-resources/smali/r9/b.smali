.class public final Lr9/b;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lr9/b;->e:I

    iput-object p2, p0, Lr9/b;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/common/log/SALogging;
    .locals 2

    iget v0, p0, Lr9/b;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lr9/b;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 14
    :sswitch_0
    check-cast p0, Lnb/f;

    .line 15
    iget-object p0, p0, Lnb/f;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    .line 16
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 17
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 18
    :sswitch_1
    check-cast p0, Lj8/m0;

    .line 19
    iget-object p0, p0, Lj8/m0;->e:Landroid/content/Context;

    .line 20
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 21
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 22
    :sswitch_2
    check-cast p0, Lla/c;

    .line 23
    iget-object p0, p0, Lla/c;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    .line 24
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 25
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 26
    :goto_0
    check-cast p0, Lvb/c;

    .line 27
    iget-object p0, p0, Lvb/c;->e:Landroid/content/Context;

    .line 28
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 29
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_2
        0x7 -> :sswitch_1
        0x11 -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget v0, p0, Lr9/b;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lr9/b;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 112
    :sswitch_0
    check-cast p0, Lcc/f;

    .line 113
    iget-object v0, p0, Lcc/f;->e:Landroid/content/Context;

    .line 114
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 115
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 116
    iget-object p0, p0, Lcc/f;->e:Landroid/content/Context;

    .line 117
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 118
    :sswitch_1
    check-cast p0, Lyb/g;

    .line 119
    iget-object v0, p0, Lyb/g;->a:Landroid/content/Context;

    .line 120
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 121
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 122
    iget-object p0, p0, Lyb/g;->a:Landroid/content/Context;

    .line 123
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 124
    :sswitch_2
    check-cast p0, Lsb/g;

    .line 125
    iget-object v0, p0, Lsb/g;->a:Landroid/content/Context;

    .line 126
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 127
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 128
    iget-object p0, p0, Lsb/g;->a:Landroid/content/Context;

    .line 129
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 130
    :sswitch_3
    check-cast p0, Lwa/d;

    .line 131
    iget-object v0, p0, Lwa/d;->a:Landroid/content/Context;

    .line 132
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 133
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 134
    iget-object p0, p0, Lwa/d;->a:Landroid/content/Context;

    .line 135
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 136
    :sswitch_4
    check-cast p0, Lta/l;

    .line 137
    iget-object v0, p0, Lta/l;->a:Landroid/content/Context;

    .line 138
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 139
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 140
    iget-object p0, p0, Lta/l;->a:Landroid/content/Context;

    .line 141
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 142
    :sswitch_5
    check-cast p0, Lpa/d;

    .line 143
    iget-object v0, p0, Lpa/d;->a:Landroid/content/Context;

    .line 144
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 145
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 146
    iget-object p0, p0, Lpa/d;->a:Landroid/content/Context;

    .line 147
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 148
    :goto_0
    check-cast p0, Lfc/m;

    .line 149
    iget-object v0, p0, Lfc/m;->a:Landroid/content/Context;

    .line 150
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 151
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 152
    iget-object p0, p0, Lfc/m;->a:Landroid/content/Context;

    .line 153
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_5
        0xa -> :sswitch_4
        0xb -> :sswitch_3
        0x13 -> :sswitch_2
        0x1a -> :sswitch_1
        0x1c -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lr9/b;->e:I

    iget-object p0, p0, Lr9/b;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 1
    :sswitch_0
    check-cast p0, Lsb/h;

    .line 2
    iget-object v0, p0, Lsb/h;->H:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    .line 3
    iget-object p0, p0, Lsb/f;->a:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result p0

    .line 4
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :sswitch_1
    check-cast p0, Lsb/b;

    .line 6
    iget v0, p0, Lsb/f;->d:I

    const v1, 0x7f0901b1

    .line 7
    invoke-virtual {p0, v1, v0}, Lsb/f;->m(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 8
    :sswitch_2
    check-cast p0, Lha/g;

    invoke-virtual {p0}, Lha/n;->C()I

    move-result v0

    invoke-virtual {p0}, Lha/n;->f()I

    move-result v1

    add-int/2addr v1, v0

    int-to-float v0, v1

    invoke-virtual {p0}, Lha/n;->f()I

    move-result v1

    int-to-float v1, v1

    .line 9
    iget p0, p0, Lha/n;->m:F

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    float-to-int p0, v0

    .line 10
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 11
    :goto_0
    check-cast p0, Lyb/k;

    .line 12
    iget v0, p0, Lyb/k;->g:I

    const v1, 0x7f09026d

    .line 13
    invoke-virtual {p0, v1, v0}, Lyb/f;->p(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_2
        0x12 -> :sswitch_1
        0x14 -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 6

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lr9/b;->e:I

    const/4 v2, 0x0

    iget-object v3, p0, Lr9/b;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    .line 63
    :pswitch_0
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_1
    invoke-virtual {p0}, Lr9/b;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 65
    :pswitch_2
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_3
    check-cast v3, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    invoke-static {v3}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lrb/i;

    if-eqz p0, :cond_0

    .line 67
    iget-object v2, p0, Lrb/i;->n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel"

    .line 68
    invoke-static {v2, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    return-object v2

    .line 69
    :pswitch_4
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 70
    :pswitch_5
    check-cast v3, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-static {v3}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lrb/e;

    if-eqz p0, :cond_1

    .line 71
    iget-object v2, p0, Lrb/e;->i:Lwb/d;

    :cond_1
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanelManager"

    .line 72
    invoke-static {v2, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2

    .line 73
    :pswitch_6
    check-cast v3, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v3}, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;->d(Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;)Lwb/b;

    move-result-object p0

    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    return-object p0

    .line 74
    :pswitch_7
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 75
    :pswitch_8
    invoke-virtual {p0}, Lr9/b;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_9
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 77
    :pswitch_a
    invoke-virtual {p0}, Lr9/b;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 78
    :pswitch_b
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 79
    :pswitch_c
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 80
    :pswitch_d
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 81
    :pswitch_e
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 82
    :pswitch_f
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 83
    :pswitch_10
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 84
    :pswitch_11
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 85
    :pswitch_12
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 86
    :pswitch_13
    check-cast v3, Lra/p0;

    .line 87
    iget-object p0, v3, Lra/p0;->a:Landroid/view/View;

    .line 88
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "parent.context"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 89
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object p0

    return-object p0

    .line 90
    :pswitch_14
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 91
    :pswitch_15
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 92
    :pswitch_16
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 93
    :pswitch_17
    check-cast v3, Lha/s;

    .line 94
    iget p0, v3, Lha/d0;->I:I

    .line 95
    div-int/lit8 p0, p0, 0x2

    .line 96
    invoke-virtual {v3}, Lha/d0;->s()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, v3, Lha/s;->Z:F

    add-float/2addr v1, v0

    invoke-virtual {v3}, Lha/s;->G()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v1, v0

    int-to-float p0, p0

    sub-float/2addr p0, v1

    .line 97
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 98
    :pswitch_18
    invoke-virtual {p0}, Lr9/b;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 99
    :pswitch_19
    check-cast v3, Lca/m;

    .line 100
    iget-object p0, v3, Lca/m;->e:Landroid/content/Context;

    .line 101
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-wide/16 v4, 0x80

    .line 103
    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v1

    .line 104
    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    const-string v0, "context.packageManager\n \u2026Long())\n                )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_2

    const-string v0, "io.branch.sdk.BranchKey"

    .line 106
    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 107
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception for reading branch key "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-object v2

    .line 108
    :pswitch_1a
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 109
    :pswitch_1b
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 110
    :pswitch_1c
    invoke-virtual {p0}, Lr9/b;->invoke()V

    return-object v0

    .line 111
    :goto_1
    invoke-virtual {p0}, Lr9/b;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 10

    iget v0, p0, Lr9/b;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object p0, p0, Lr9/b;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 30
    :sswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    .line 31
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->t:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    .line 32
    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 33
    :cond_0
    iput-object v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;->t:Lkotlinx/coroutines/Job;

    return-void

    .line 34
    :sswitch_1
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;

    .line 35
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz p0, :cond_1

    .line 36
    invoke-virtual {p0}, Lhb/i0;->x0()V

    :cond_1
    return-void

    .line 37
    :sswitch_2
    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    .line 38
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v0, :cond_2

    .line 39
    iget-object v0, v0, Lbb/i;->h:Lhb/i0;

    if-eqz v0, :cond_2

    .line 40
    invoke-virtual {v0}, Lhb/i0;->f1()V

    .line 41
    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v0, :cond_3

    .line 42
    iget-object v0, v0, Lbb/i;->h:Lhb/i0;

    if-eqz v0, :cond_3

    .line 43
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Lhb/i0;->g1(Landroid/view/View;)V

    :cond_3
    return-void

    .line 44
    :sswitch_3
    check-cast p0, Leb/h1;

    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-static {p0, v1, v2, v1, v0}, Leb/o0;->x(Leb/o0;ILcom/honeyspace/sdk/HoneyState;ZI)V

    return-void

    .line 45
    :sswitch_4
    check-cast p0, Lj8/m0;

    .line 46
    iget-object v0, p0, Lj8/m0;->l:Ljava/lang/Object;

    .line 47
    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iget-object p0, p0, Lj8/m0;->k:Ljava/lang/Object;

    check-cast p0, Lhb/i0;

    .line 48
    iget p0, p0, Lhb/i0;->i:I

    .line 49
    iput p0, v0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    return-void

    .line 50
    :sswitch_5
    check-cast p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object p0

    invoke-virtual {p0}, Lf9/k2;->c()V

    return-void

    .line 51
    :sswitch_6
    check-cast p0, Lr9/n;

    .line 52
    invoke-virtual {p0}, Lr9/n;->m()Z

    return-void

    .line 53
    :sswitch_7
    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;

    .line 54
    iget-object v0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->tipCardDataManager:Lf9/k2;

    if-eqz v0, :cond_5

    .line 55
    invoke-virtual {v0}, Lf9/k2;->c()V

    .line 56
    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->searchableManager:Lf9/p1;

    if-eqz p0, :cond_4

    const-string v0, "BRANCH"

    .line 57
    invoke-virtual {p0, v0, v1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    return-void

    :cond_4
    const-string p0, "searchableManager"

    .line 58
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    const-string p0, "tipCardDataManager"

    .line 59
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    .line 60
    :goto_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string p0, "context"

    invoke-static {v1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "101"

    const-string v3, "1005"

    const-wide/16 v4, 0x0

    const-string v6, "1"

    const/4 v7, 0x0

    const/16 v8, 0x28

    const/4 v9, 0x0

    .line 62
    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_7
        0x1 -> :sswitch_6
        0x2 -> :sswitch_5
        0xc -> :sswitch_4
        0xd -> :sswitch_3
        0xe -> :sswitch_2
        0xf -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method
