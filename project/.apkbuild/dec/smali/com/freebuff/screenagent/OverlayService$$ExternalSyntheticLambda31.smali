.class public final synthetic Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/OverlayService;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda31;->f$0:Lcom/freebuff/screenagent/OverlayService;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda31;->f$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-virtual {v0, p1, p2}, Lcom/freebuff/screenagent/OverlayService;->lambda$installChatInsetsListener$17$com-freebuff-screenagent-OverlayService(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
