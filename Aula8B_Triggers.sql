-- Aluno: Diego Francischette Blanco - PT3036278

CREATE TRIGGER dbo.trigger_prevent_assignment_teaches
ON dbo.teaches
AFTER INSERT, UPDATE AS
IF (ROWCOUNT_BIG() = 0)
RETURN;

BEGIN
    IF EXISTS (
        SELECT t.ID, t.[year]
        FROM dbo.teaches t
        INNER JOIN inserted i ON t.ID = i.ID AND t.[year] = i.[year]
        GROUP BY t.ID, t.[year]
        HAVING COUNT(*) > 2
    )
    BEGIN
        RAISERROR('O instrutor não pode ter mais de 2 atribuições de aulas no mesmo ano.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END