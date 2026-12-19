.class public final enum Landroidx/picker/features/composable/widget/d;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Le2/e;


# static fields
.field public static final enum i:Landroidx/picker/features/composable/widget/d;

.field public static final enum j:Landroidx/picker/features/composable/widget/d;

.field public static final enum k:Landroidx/picker/features/composable/widget/d;

.field public static final enum l:Landroidx/picker/features/composable/widget/d;

.field public static final synthetic m:[Landroidx/picker/features/composable/widget/d;


# instance fields
.field public final e:I

.field public final h:Ljava/lang/Class;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Landroidx/picker/features/composable/widget/d;

    const-class v1, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;

    const-string v2, "Switch"

    const/4 v3, 0x0

    const v4, 0x7f0d0116

    invoke-direct {v0, v2, v3, v4, v1}, Landroidx/picker/features/composable/widget/d;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v0, Landroidx/picker/features/composable/widget/d;->i:Landroidx/picker/features/composable/widget/d;

    new-instance v1, Landroidx/picker/features/composable/widget/d;

    const-class v2, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    const-string v5, "AllAppsSwitch"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v4, v2}, Landroidx/picker/features/composable/widget/d;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v1, Landroidx/picker/features/composable/widget/d;->j:Landroidx/picker/features/composable/widget/d;

    new-instance v2, Landroidx/picker/features/composable/widget/d;

    const v4, 0x7f0d0111

    const-class v5, Landroidx/picker/features/composable/widget/ComposableActionViewHolder;

    const-string v7, "Action"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v4, v5}, Landroidx/picker/features/composable/widget/d;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v2, Landroidx/picker/features/composable/widget/d;->k:Landroidx/picker/features/composable/widget/d;

    new-instance v4, Landroidx/picker/features/composable/widget/d;

    const v5, 0x7f0d0113

    const-class v7, Landroidx/picker/features/composable/widget/ComposableExpanderViewHolder;

    const-string v9, "Expander"

    const/4 v10, 0x3

    invoke-direct {v4, v9, v10, v5, v7}, Landroidx/picker/features/composable/widget/d;-><init>(Ljava/lang/String;IILjava/lang/Class;)V

    sput-object v4, Landroidx/picker/features/composable/widget/d;->l:Landroidx/picker/features/composable/widget/d;

    const/4 v5, 0x4

    new-array v5, v5, [Landroidx/picker/features/composable/widget/d;

    aput-object v0, v5, v3

    aput-object v1, v5, v6

    aput-object v2, v5, v8

    aput-object v4, v5, v10

    sput-object v5, Landroidx/picker/features/composable/widget/d;->m:[Landroidx/picker/features/composable/widget/d;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/Class;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Landroidx/picker/features/composable/widget/d;->e:I

    iput-object p4, p0, Landroidx/picker/features/composable/widget/d;->h:Ljava/lang/Class;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroidx/picker/features/composable/widget/d;
    .locals 1

    const-class v0, Landroidx/picker/features/composable/widget/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Landroidx/picker/features/composable/widget/d;

    return-object p0
.end method

.method public static values()[Landroidx/picker/features/composable/widget/d;
    .locals 1

    sget-object v0, Landroidx/picker/features/composable/widget/d;->m:[Landroidx/picker/features/composable/widget/d;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroidx/picker/features/composable/widget/d;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    iget p0, p0, Landroidx/picker/features/composable/widget/d;->e:I

    return p0
.end method

.method public final b()Ljava/lang/Class;
    .locals 0

    iget-object p0, p0, Landroidx/picker/features/composable/widget/d;->h:Ljava/lang/Class;

    return-object p0
.end method
