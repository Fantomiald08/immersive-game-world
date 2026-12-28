import { beforeEach, describe, expect, it, vi } from "vitest";

const { rpc } = vi.hoisted(() => ({ rpc: vi.fn() }));
vi.mock("@/integrations/supabase/client", () => ({ supabase: { rpc } }));
import { equiperArticle } from "./boutique-data";

describe("équipement de boutique", () => {
  beforeEach(() => {
    rpc.mockReset();
    rpc.mockResolvedValue({ error: null });
  });

  it("équipe l'article choisi", async () => {
    await equiperArticle("badge", "badge-cafe");
    expect(rpc).toHaveBeenCalledWith("equiper_article", {
      categorie_choisie: "badge", article_id: "badge-cafe",
    });
  });

  it("retire l'équipement sans transmettre un identifiant nul", async () => {
    await equiperArticle("badge", null);
    expect(rpc).toHaveBeenCalledWith("retirer_equipement", { categorie_choisie: "badge" });
  });

  it("conserve le refus du serveur", async () => {
    const error = new Error("Équipement refusé");
    rpc.mockResolvedValue({ error });
    await expect(equiperArticle("badge", "badge-cafe")).rejects.toThrow("Équipement refusé");
  });
});