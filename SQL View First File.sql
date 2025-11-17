Create View PercentPopulationVaccinated as
select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations,
sum(convert(int,vac.new_vaccinations)) Over (Partition by dea.location order by dea.location,
dea.date) as RollingPeopleVaccinaed
From PortfolioProject..CovidDeaths dea
Join PortfolioProject..CovidVaccinations vac
On dea.location=vac.location and dea.date=vac.date
Where dea.continent is not Null
--order by 2,3

Select*
From PercentPopulationVaccinated