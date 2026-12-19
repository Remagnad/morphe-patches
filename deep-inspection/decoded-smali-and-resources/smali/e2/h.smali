.class public final enum Le2/h;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Le2/g;


# static fields
.field public static final enum j:Le2/h;

.field public static final enum k:Le2/h;

.field public static final enum l:Le2/h;

.field public static final enum m:Le2/h;

.field public static final enum n:Le2/h;

.field public static final enum o:Le2/h;

.field public static final enum p:Le2/h;

.field public static final enum q:Le2/h;

.field public static final synthetic r:[Le2/h;


# instance fields
.field public final e:Lh2/b;

.field public final h:Lg2/a;

.field public final i:Landroidx/picker/features/composable/widget/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 20

    new-instance v6, Le2/h;

    const-string v1, "TextOnly"

    const/4 v2, 0x0

    const/4 v3, 0x0

    sget-object v13, Lg2/a;->e:Lg2/a;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v4, v13

    invoke-direct/range {v0 .. v5}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v6, Le2/h;->j:Le2/h;

    new-instance v0, Le2/h;

    const-string v8, "Switch"

    const/4 v9, 0x1

    const/16 v17, 0x0

    sget-object v12, Landroidx/picker/features/composable/widget/d;->i:Landroidx/picker/features/composable/widget/d;

    const/4 v10, 0x0

    move-object v7, v0

    move-object v11, v13

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v0, Le2/h;->k:Le2/h;

    new-instance v1, Le2/h;

    const-string v15, "AllSwitch"

    const/16 v16, 0x2

    const/16 v18, 0x0

    sget-object v19, Landroidx/picker/features/composable/widget/d;->j:Landroidx/picker/features/composable/widget/d;

    move-object v14, v1

    invoke-direct/range {v14 .. v19}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v1, Le2/h;->l:Le2/h;

    new-instance v2, Le2/h;

    const-string v8, "CheckBox"

    const/4 v9, 0x3

    sget-object v3, Lh2/b;->j:Lh2/b;

    const/4 v12, 0x0

    move-object v7, v2

    move-object v10, v3

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v2, Le2/h;->m:Le2/h;

    new-instance v4, Le2/h;

    const-string v8, "CheckBox_Action"

    const/4 v9, 0x4

    sget-object v5, Landroidx/picker/features/composable/widget/d;->k:Landroidx/picker/features/composable/widget/d;

    move-object v7, v4

    move-object v12, v5

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v4, Le2/h;->n:Le2/h;

    new-instance v14, Le2/h;

    const-string v8, "CheckBox_Expander"

    const/4 v9, 0x5

    sget-object v12, Landroidx/picker/features/composable/widget/d;->l:Landroidx/picker/features/composable/widget/d;

    move-object v7, v14

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v14, Le2/h;->o:Le2/h;

    new-instance v3, Le2/h;

    const-string v8, "Radio"

    const/4 v9, 0x6

    sget-object v15, Lh2/b;->i:Lh2/b;

    const/4 v12, 0x0

    move-object v7, v3

    move-object v10, v15

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v3, Le2/h;->p:Le2/h;

    new-instance v16, Le2/h;

    const-string v8, "Radio_Action"

    const/4 v9, 0x7

    move-object/from16 v7, v16

    move-object v12, v5

    invoke-direct/range {v7 .. v12}, Le2/h;-><init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V

    sput-object v16, Le2/h;->q:Le2/h;

    const/16 v5, 0x8

    new-array v5, v5, [Le2/h;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v6, 0x1

    aput-object v0, v5, v6

    const/4 v0, 0x2

    aput-object v1, v5, v0

    const/4 v0, 0x3

    aput-object v2, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    const/4 v0, 0x5

    aput-object v14, v5, v0

    const/4 v0, 0x6

    aput-object v3, v5, v0

    const/4 v0, 0x7

    aput-object v16, v5, v0

    sput-object v5, Le2/h;->r:[Le2/h;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILh2/b;Lg2/a;Landroidx/picker/features/composable/widget/d;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Le2/h;->e:Lh2/b;

    iput-object p4, p0, Le2/h;->h:Lg2/a;

    iput-object p5, p0, Le2/h;->i:Landroidx/picker/features/composable/widget/d;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Le2/h;
    .locals 1

    const-class v0, Le2/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Le2/h;

    return-object p0
.end method

.method public static values()[Le2/h;
    .locals 1

    sget-object v0, Le2/h;->r:[Le2/h;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Le2/h;

    return-object v0
.end method


# virtual methods
.method public final a()Le2/e;
    .locals 0

    iget-object p0, p0, Le2/h;->e:Lh2/b;

    return-object p0
.end method

.method public final b()Le2/e;
    .locals 0

    iget-object p0, p0, Le2/h;->i:Landroidx/picker/features/composable/widget/d;

    return-object p0
.end method

.method public final c()Le2/e;
    .locals 0

    iget-object p0, p0, Le2/h;->h:Lg2/a;

    return-object p0
.end method

.method public final d()Le2/e;
    .locals 0

    sget-object p0, Landroidx/picker/features/composable/title/a;->e:Landroidx/picker/features/composable/title/a;

    return-object p0
.end method
