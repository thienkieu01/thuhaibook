/*
  Warnings:

  - A unique constraint covering the columns `[CopyID]` on the table `Reviews` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `CopyID` to the `Reviews` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "Reviews" ADD COLUMN     "CopyID" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "Users" ADD COLUMN     "ResetCode" TEXT,
ADD COLUMN     "ResetCodeExpiresAt" TIMESTAMP(3);

-- CreateIndex
CREATE UNIQUE INDEX "Reviews_CopyID_key" ON "Reviews"("CopyID");

-- AddForeignKey
ALTER TABLE "Reviews" ADD CONSTRAINT "Reviews_CopyID_fkey" FOREIGN KEY ("CopyID") REFERENCES "BookCopies"("CopyID") ON DELETE CASCADE ON UPDATE CASCADE;
