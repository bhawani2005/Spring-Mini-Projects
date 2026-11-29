package com.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.entity.SpaceMission;

public interface SpaceMissionRepository extends JpaRepository<SpaceMission, Long> {

	@Query("from SpaceMission sm where sm.agencyName like ?1")
	List<SpaceMission> findAllMissionByAgencyName(String name);

	@Query("from SpaceMission sm where sm.destination like ?1")
	List<SpaceMission> findMissionByDestination(String destination);

	@Query("from SpaceMission sm where sm.budget > ?1")
	List<SpaceMission> findMissionBudgetGreterThen(double budget);

	@Query("from SpaceMission sm where sm.launchYear < ?1")
	List<SpaceMission> findMissionLunchAfterAYear(int year);

	@Query("from SpaceMission sm where sm.missionStatus like ?1")
	List<SpaceMission> findMissionByMissionStatus(String status);

	@Query("from SpaceMission sm where sm.agencyName like ?1and sm.destination like ?2")
	List<SpaceMission> findMissionByAgencyNameAndDestination(String agencyName, String destination);

	@Query("from SpaceMission sm where sm.budget between ?1and ?2")
	List<SpaceMission> findMissionByBudgetRange(double startBudget, double endBudget);

	@Query("FROM SpaceMission sm ORDER BY sm.launchYear ASC")
	List<SpaceMission> findAllMissionInYearOrder();
	
	@Query("SELECT MAX(sm.budget) FROM SpaceMission sm")
	double findMaxBudget();
	
	@Query("SELECT MIN(sm.budget) FROM SpaceMission sm")
	double findMinBudget();
	
	@Query("SELECT COUNT(1) FROM SpaceMission sm where sm.agencyName like ?1")
	int countByAgency(String agency);
	
	@Query("SELECT AVG(sm.budget) FROM SpaceMission sm")
	double findAvgBudgetOfAllMission();
	
	@Query("UPDATE SpaceMission sm SET sm.missionStatus = ?1 WHERE sm.missionId like ?2")
	void updateMissionStatusById(String status, long id);
}
